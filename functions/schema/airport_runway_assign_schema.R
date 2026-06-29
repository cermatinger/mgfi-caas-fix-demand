########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS AirspaceAssignment data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_airport_runway_assign_schema <- function(spark_connection) {
  
  point_schema <- struct_type(
    sc,
    struct_fields = c(struct_field(spark_connection,"time", long_type(spark_connection)),
                      struct_field(spark_connection, "runway_key", string_type(spark_connection))
    )
  )
  
  ara_schema <- struct_type(
    sc,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "track_key", string_type(spark_connection)),
                      struct_field(spark_connection, "airport_id_faa", string_type(spark_connection)),
                      struct_field(spark_connection, "airport_id_icao", string_type(spark_connection)),
                      struct_field(spark_connection, "runway_id", string_type(spark_connection)),
                      struct_field(spark_connection, "pt", point_schema)
    )
  )

}