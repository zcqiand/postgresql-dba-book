// ...（略：package/imports 与类声明，见仓库源文件）

  private static final List<SummaryColumn> SUMMARY_COLUMNS =
      List.of(
          new SummaryColumn().key("commissionCode").label("委托编号"),
          new SummaryColumn().key("categoryCode").label("报告类别"),
          new SummaryColumn().key("projectName").label("工程名称"),
          new SummaryColumn().key("flowStatus").label("流程状态"),
          new SummaryColumn().key("result").label("结论"),
          new SummaryColumn().key("reportCode").label("报告编号"));

// ...（略：MATERIAL_KEYWORDS 码表、字段注入构造器与 getDashboardStats，见仓库源文件）

  /**
   * 报告汇总：按 categoryCode（ALL = 全表）过滤当前租户的接样单，输出列 + 行。
   *
   * <p>dateFrom/dateTo 简化为 commissionDate 前缀匹配（YYYY-MM-DD 字符串字典序与日期序一致）。 null 视作无界。
   */
  public SummaryData getReportSummary(
      String tenantId, String categoryCode, String dateFrom, String dateTo) {
    String cat = categoryCode == null || categoryCode.isBlank() ? CATEGORY_ALL : categoryCode;
    String from = dateFrom == null ? "" : dateFrom;
    String to = dateTo == null ? "" : dateTo;

    List<SampleReceiptEntity> rows = receiptRepo.summary(tenantId, cat, from, to);

    List<Map<String, String>> rendered = rows.stream().map(SummaryService::renderRow).toList();
    return new SummaryData()
        .summaryName("报告汇总（" + cat + "）")
        .columns(SUMMARY_COLUMNS)
        .rows(rendered);
  }

// ...（略：getDashboardStats 主体，见仓库源文件）

  /**
   * categoryCode → 材料类型。 码表全量预载后内存匹配——逐条 {@code summaryNameFor} 是 N+1（210 receipts × JPQL ≈
   * 46s，live contract-test 8s timeout 必挂），禁止回退。
   */
  private String materialOf(String categoryCode, Map<String, String> summaryNameByCode) {
    if (categoryCode == null) return null;
    String summaryName = summaryNameByCode.getOrDefault(categoryCode, "");
    for (Map.Entry<String, String> e : MATERIAL_KEYWORDS.entrySet()) {
      for (String kw : e.getValue().split("\\|")) {
        if (summaryName.contains(kw)) return e.getKey();
      }
    }
    return null;
  }