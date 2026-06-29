########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS FusedScheduleSchema data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_holding_schema <- function(spark_connection) {
  # Holding schema
  holding_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "track_key", string_type(spark_connection)),
                      struct_field(spark_connection, "lateral_key", string_type(spark_connection))
                      
    )
  )
  
  # Return
  holding_schema
  
}