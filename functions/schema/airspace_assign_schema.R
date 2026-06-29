########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS AirspaceAssignment data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################


library(sparklyr.cit)

get_air_assign_schema <- function(spark_connection) {
  
  # Point schema
  air_assign_point_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "time", long_type(spark_connection)),
                      struct_field(spark_connection, "latitude", double_type(spark_connection)),
                      struct_field(spark_connection, "longitude", double_type(spark_connection))
    )
  )
  
  
  # AirspaceAssignment schema
  air_assign_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "track_key", string_type(spark_connection)),
                      struct_field(spark_connection, "airspace_key", string_type(spark_connection)),
                      struct_field(spark_connection, "known_visit_duration", double_type(spark_connection)),
                      struct_field(spark_connection, "estimated_visit_duration", double_type(spark_connection)),
                      struct_field(spark_connection, "entry_point", air_assign_point_schema),
                      struct_field(spark_connection, "exit_point", air_assign_point_schema)
    )
  )
  
  # Return
  air_assign_schema
  
}


