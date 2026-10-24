// ...（略：list/create/update/delete 与 DTO 映射，见仓库源文件）

  @Override
  public ResponseEntity<OAuthClient> adminClientsSetClientStatus(
      String clientId, AdminClientsSetClientStatusRequest body) {
    OauthClient e =
        clients
            .findByClientId(clientId)
            .orElseThrow(() -> new NoSuchElementException("client " + clientId));
    if (body.getStatus() != null) e.setStatus(body.getStatus().shortValue());
    return ResponseEntity.ok(toDto(clients.save(e)));
  }