@Entity
@Table(name = "inspection_object_parameters")
// 复合主键类：两列共同唯一，业务上同一对象-参数组合只允许登记一次
@IdClass(ObjectParameterKey.class)
public class InspectionObjectParameterEntity {

  @Id
  @Column(name = "inspection_object_code", length = 64, nullable = false)
  private String inspectionObjectCode;

  @Id
  @Column(name = "inspection_parameter_code", length = 64, nullable = false)
  private String inspectionParameterCode;

  // STRING 枚举直接写常量名，与 PG enum 标签同款大写，
  // 避免序号枚举在字典重排时错位
  @Enumerated(EnumType.STRING)
  @Column(name = "qualification_level", nullable = false)
  private QualificationLevel qualificationLevel = QualificationLevel.QUALIFIED;

  @Column(name = "source_page")
  private Integer sourcePage;

  @Column(name = "remark")
  private String remark;

  // ...（created_at/updated_at 略）