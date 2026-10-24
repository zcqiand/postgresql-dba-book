@Entity
@Table(name = "contracts")
public class ContractEntity {

  // 主键是应用层 uuid 字符串：分库/合并数据时无需协调数据库序列
  @Id
  @Column(name = "id", length = 64, nullable = false)
  private String id;

  @Column(name = "contract_code", length = 64, nullable = false)
  private String contractCode;

  @Column(name = "client_unit", nullable = false)
  private String clientUnit;

  @Column(name = "project_name", nullable = false)
  private String projectName;

  // ...（其余业务字段略）

  // Converter 桥接 Java 枚举与 PG text 列（仓内 8 个枚举列已 TEXT 化）
  @Convert(converter = ContractStatusConverter.class)
  @Column(name = "status", nullable = false)
  private ContractStatus status;

  @Column(name = "tenant_id", length = 64, nullable = false)
  private String tenantId = "";

  @Column(name = "created_at", nullable = false)
  private String createdAt = "";

  @Column(name = "updated_at", nullable = false)
  private String updatedAt = "";