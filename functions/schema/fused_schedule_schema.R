########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS FusedScheduleSchema data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

# Fused schedule schema
get_fused_schedule_schema <- function(spark_connection) {
  
  # Fused schedule schema
  fsd_sched_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "track_key", string_type(spark_connection)),
                      struct_field(spark_connection, "scheduled_departure_time", long_type(spark_connection)),
                      struct_field(spark_connection, "scheduled_arrival_time", long_type(spark_connection)),
                      struct_field(spark_connection, "schedule_keys", array_type(spark_connection, string_type(spark_connection))),
                      struct_field(spark_connection, "iata_dep_apt", string_type(spark_connection)),
                      struct_field(spark_connection, "iata_arr_apt", string_type(spark_connection)),
                      struct_field(spark_connection, "icao_dep_apt", string_type(spark_connection)),
                      struct_field(spark_connection, "icao_arr_apt", string_type(spark_connection)),
                      struct_field(spark_connection, "asgn_icao_arr_apt", string_type(spark_connection)),
                      struct_field(spark_connection, "iata_carrier_code", string_type(spark_connection)),
                      struct_field(spark_connection, "icao_carrier_code", string_type(spark_connection)),
                      struct_field(spark_connection, "flight_no", string_type(spark_connection)),
                      struct_field(spark_connection, "reported_callsign", string_type(spark_connection)),
                      struct_field(spark_connection, "tailnumber", string_type(spark_connection))
    )
  )
  
  # Return
  fsd_sched_schema

}