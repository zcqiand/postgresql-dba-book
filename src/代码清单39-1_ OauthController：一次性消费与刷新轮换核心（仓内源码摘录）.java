// ...（略：package/imports 与 authorize 端点，见仓库源文件）

  /** authorization_code grant：code 一次性消费 + 过期校验（I27 重放 → 400）。 */
  private ResponseEntity<TokenResponse> exchangeAuthorizationCode(
      OauthClient client, TokenRequest body) {
    // ...（略：code/redirectUri 非空校验，见仓库源文件）
    OauthCode row =
        codes
            .findByCode(body.getCode())
            .filter(c -> client.getClientId().equals(c.getClientId()))
            .orElseThrow(() -> new IllegalArgumentException("INVALID_GRANT: code 不存在或已被使用"));
    if (row.getExpiresAt() != null && row.getExpiresAt().isBefore(OffsetDateTime.now())) {
      codes.delete(row);
      throw new IllegalArgumentException("INVALID_GRANT: expired code");
    }
    // ...（略：redirect_uri 一致性校验，见仓库源文件）
    // 一次性消费：删 code 行，防重放
    codes.delete(row);
    // ...（略：签发 token 对并返回，见仓库源文件）
  }

  /** refresh_token grant：rotate（I28 未知 / 已撤销 refreshToken → 400，此前恒 200）。 */
  private ResponseEntity<TokenResponse> rotateRefreshToken(OauthClient client, TokenRequest body) {
    // ...（略：refreshToken 非空校验，见仓库源文件）
    OauthRefreshToken rt =
        refreshTokens
            .findByRefreshToken(body.getRefreshToken())
            .orElseThrow(
                () -> new IllegalArgumentException("INVALID_GRANT: refreshToken 不存在或已被使用"));
    if (Boolean.TRUE.equals(rt.getRevoked())) {
      throw new IllegalArgumentException("INVALID_GRANT: revoked refresh_token");
    }
    // rotate：旧 rt 标 revoked
    rt.setRevoked(true);
    refreshTokens.save(rt);
    // 新 refresh 行的 client_id 以旧 rt 行绑定的值为准（登录时已过 FK 校验），不信任请求体。
    // ...（略：签发新 token 对并返回，见仓库源文件）
  }