########################################################################################################################
# Spark schema to hold data from MGFI:CAAS FlightPlanSingapore data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)


get_fp_singapore_schema <- function(spark_connection) {
  # Flight Plans Route schema
  fp_sing_string_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "creation_time", long_type(spark_connection)),
                      struct_field(spark_connection, "icao_route_string", string_type(spark_connection))
    )
  )
  
  
  # Flight Plans schema
  fp_sing_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "primary_key", string_type(spark_connection)),
                      struct_field(spark_connection, "callsign", string_type(spark_connection)),
                      struct_field(spark_connection, "aircraft_type", string_type(spark_connection)),
                      struct_field(spark_connection, "actual_departure_time", long_type(spark_connection)),
                      struct_field(spark_connection, "actual_arrival_time", long_type(spark_connection)),
                      struct_field(spark_connection, "actual_departure_airport", string_type(spark_connection)),
                      struct_field(spark_connection, "actual_arrival_airport", string_type(spark_connection)),
                      struct_field(spark_connection, "flight_plans", array_type(spark_connection, fp_sing_string_schema))
                      
    )
  )
  
  # Return
  fp_sing_schema
}