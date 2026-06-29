########################################################################################################################
# Spark schema to hold data from MGFI:CAAS FlightPlanTrajectories data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_fp_traj_schema <- function(spark_connection) {

  # Point schema
  fpt_point_schema <- struct_type(
    spark_connection,
    struct_fields = c(
      struct_field(spark_connection, "time", long_type(spark_connection)),
      struct_field(spark_connection, "altitude", double_type(spark_connection)),
      struct_field(spark_connection, "speed", double_type(spark_connection)),
      struct_field(spark_connection, "longitude", double_type(spark_connection)),
      struct_field(spark_connection, "latitude", double_type(spark_connection)),
      struct_field(spark_connection, "fix", string_type(spark_connection)),
      struct_field(spark_connection, "phase", string_type(spark_connection))
    )
  )

  
  # Segment schema
  fpt_segments_schema <- struct_type(
    spark_connection,
    struct_fields = c(
      struct_field(spark_connection, "points",  array_type(spark_connection, fpt_point_schema)),
      struct_field(spark_connection, "route", array_type(spark_connection, string_type(spark_connection)))
    )
  )
  
  # Flight Plan Trajectories schema
  fpt_schema <- struct_type(
    spark_connection,
    struct_fields = c(
      struct_field(spark_connection, "primary_key", string_type(spark_connection)),
      struct_field(spark_connection, "callsign", string_type(spark_connection)),
      struct_field(spark_connection, "num_of_segments", integer_type(spark_connection)),
      struct_field(spark_connection, "segments", array_type(spark_connection, fpt_segments_schema)),
      struct_field(spark_connection, "file_postfix_start", long_type(spark_connection)),
      struct_field(spark_connection, "file_postfix_end", long_type(spark_connection)),
      struct_field(spark_connection, "flight_plan_key", string_type(spark_connection))
    )
  )
  
  # Return
  fpt_schema
  
}
