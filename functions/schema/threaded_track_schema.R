########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS ThreadedTrack data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

# Point schema
get_threaded_track_schema <- function(spark_connection) {
  
  # Point schema
  th_track_point_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "time", long_type(spark_connection)),
                      struct_field(spark_connection, "altitude", float_type(spark_connection)),
                      #struct_field(spark_connection, "speed", float_type(spark_connection)),
                      struct_field(spark_connection, "longitude", double_type(spark_connection)),
                      struct_field(spark_connection, "latitude", double_type(spark_connection))
                      
    )
  )
  
  
  # Threaded Track schema
  th_track_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "num_points", integer_type(spark_connection)),
                      struct_field(spark_connection, "callsign", string_type(spark_connection)),
                      struct_field(spark_connection, "points", array_type(spark_connection, th_track_point_schema)),
                      struct_field(spark_connection, "source_keys", array_type(spark_connection, string_type(spark_connection))),
                      struct_field(spark_connection, "start_time", long_type(spark_connection)),
                      struct_field(spark_connection, "end_time", long_type(spark_connection)),
                      struct_field(spark_connection, "mode_s_code", string_type(spark_connection)),
                      struct_field(spark_connection, "duration_in_minutes", double_type(spark_connection)),
                      struct_field(spark_connection, "duration_in_nm", double_type(spark_connection))
  
    )
  )
  
  
  # Return
  th_track_schema
  
}