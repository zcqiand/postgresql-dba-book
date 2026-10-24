/**
 * V010__init_param_interfaces.sql — 参数界面（M06.F08）。PK = code。
 * 平台级字典（无 tenant_id，per V012 备注）。
 * config 是 jsonb（Map<String,Object>），写库时序列化 JSON 字符串。
 */
@Entity
@Table(name = "inspection_param_interfaces")
public class ParamInterfaceEntity {

  @Id
  @Column(name = "code", length = 64, nullable = false)
  private String code;

  // ...（name/component_path/is_official/sort_order 等字段略）

  // 与 SampleEntity.ext 同一套 JSONB 机制，但 Java 侧以 String 存储、
  // 写库时序列化 JSON：结构由管理端定义，实体侧不做强类型
  @JdbcTypeCode(SqlTypes.JSON)
  @Column(name = "config", columnDefinition = "jsonb")
  private String config;

  // ...（created_at/updated_at 与 getter/setter 略）
}