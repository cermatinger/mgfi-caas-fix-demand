########################################################################################################################
# Spark schema to hold data from MGFI and Fr24Segment data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_fr24_schema <- function(spark_connection) {

  # Point schema
  fr24_point_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "time", long_type(spark_connection)),
                      struct_field(spark_connection, "longitude", double_type(spark_connection)),
                      struct_field(spark_connection, "latitude", double_type(spark_connection))
    )
  )
  
  # Fr24 schema
  fr24_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "num_points", integer_type(spark_connection)),
                      struct_field(spark_connection, "points", array_type(spark_connection, fr24_point_schema)),
                      struct_field(spark_connection, "callsign", string_type(spark_connection))
    )
  )
  
  # Return
  fr24_schema

}
