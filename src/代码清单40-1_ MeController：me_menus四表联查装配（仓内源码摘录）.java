// ...（略：package/imports 与 /me、/me/tenants、switch 端点，见仓库源文件）

  public Map<String, List<EffectiveMenuNode>> assembleMenus(UUID userId) {
    // 1. tenant_member
    List<TenantMember> myMemberships = members.findByUserId(userId);
    if (myMemberships.isEmpty()) {
      return Map.of();
    }

    // 2. member → roles
    List<UUID> memberIds = myMemberships.stream().map(TenantMember::getId).toList();
    List<TenantMemberRole> bindings = memberRoles.findByMemberIds(memberIds);
    if (bindings.isEmpty()) {
      return Map.of();
    }
    List<UUID> roleIds = bindings.stream().map(TenantMemberRole::getRoleId).toList();

    // 3. role → menus
    List<SysRoleMenu> grants = roleMenus.findByRoleIds(roleIds);
    if (grants.isEmpty()) {
      return Map.of();
    }
    List<UUID> menuIds = grants.stream().map(SysRoleMenu::getMenuId).toList();

    // 4. menus → flat list
    List<SysMenu> flat = menus.findAllById(menuIds);

    // 5. group by clientId, build tree per client
    // ...（略：按 client 分组与建树，见仓库源文件）
  }