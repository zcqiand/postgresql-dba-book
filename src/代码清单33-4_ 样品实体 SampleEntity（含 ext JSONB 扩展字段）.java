@Entity
@Table(name = "samples")
public class SampleEntity {

  @Id
  @Column(name = "id", length = 64, nullable = false)
  private String id;

  // 逻辑外键：样品必须挂在某张接样单下
  @Column(name = "receipt_id", length = 64, nullable = false)
  private String receiptId;

  @Column(name = "sample_code", length = 64, nullable = false)
  private String sampleCode;

  // ...（model/specification/grade 等样品属性字段略）

  // jsonb 扩展位：各类样品的长尾属性都收在这里，
  // 新增属性不改表结构，也不用停机迁移
  @JdbcTypeCode(SqlTypes.JSON)
  @Column(name = "ext", columnDefinition = "jsonb", nullable = false)
  private Map<String, String> ext = new java.util.HashMap<>();

  // ...（remark 等其余字段略）

  @Column(name = "tenant_id", length = 64, nullable = false)
  private String tenantId = "";

  @Column(name = "created_at", nullable = false)
  private String createdAt = "";

  @Column(name = "updated_at", nullable = false)
  private String updatedAt = "";