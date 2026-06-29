########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS FusedScheduleSchema data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_segmentation_schema_2 <- function(spark_connection) {
  # Holding schema
  segmentation_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "longitude", double_type(spark_connection)),
                      struct_field(spark_connection, "latitude", double_type(spark_connection)),
                      struct_field(spark_connection, "unix_time", integer_type(spark_connection)),
                      struct_field(spark_connection, "label", long_type(spark_connection))
                      
    )
  )
  
  # Return
  segmentation_schema
  
}