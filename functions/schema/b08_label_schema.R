########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS FusedScheduleSchema data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_b08_schema <- function(spark_connection) {
  # Holding schema
  segmentation_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "longitude", double_type(spark_connection)),
                      struct_field(spark_connection, "latitude", double_type(spark_connection)),
                      struct_field(spark_connection, "time", string_type(spark_connection)),
                      struct_field(spark_connection, "tbb_B08", double_type(spark_connection))
                      
    )
  )
  
  # Return
  segmentation_schema
  
}