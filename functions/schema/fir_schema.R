########################################################################################################################
# Spark schema to hold data from MGFI and MGFI:CAAS FlightInformationRegion data at
# mgfi-caas -- https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3Acaas-3.1
# mgfi --      https://tdp.mitre.org/metadata/availability?input_root=hbase%3A%2F%2Fhdp1-ha%2Fmgfi%3A3.1
########################################################################################################################

library(sparklyr.cit)

get_fir_schema <- function(spark_connection) {

  # Boundary schema
  boundary_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "latitude", double_type(spark_connection)),
                      struct_field(spark_connection, "longitude", double_type(spark_connection)),
                      struct_field(spark_connection, "sequence_number", integer_type(spark_connection))
    )
  )
  
  # Polygon schema
  polygon_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "boundary", array_type(spark_connection, boundary_schema))
    )
  )
  
  # Module schema
  module_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "identifier", string_type(spark_connection)),
                      struct_field(spark_connection, "polygon", polygon_schema),
                      struct_field(spark_connection, "floor", double_type(spark_connection)),
                      struct_field(spark_connection, "ceiling", double_type(spark_connection))
    )
  )
  
  # Geometry schema
  geometry_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection, "modules", array_type(spark_connection, module_schema))
    )
  )
  
  
  # Fir schema
  fir_schema <- struct_type(
    spark_connection,
    struct_fields = c(struct_field(spark_connection,"primary_key", string_type(spark_connection)),
                      struct_field(spark_connection,"fir_name", string_type(spark_connection)),
                      struct_field(spark_connection,"icao_code", string_type(spark_connection)),
                      struct_field(spark_connection,"region", string_type(spark_connection)),
                      struct_field(spark_connection,"country_so", string_type(spark_connection)),
                      struct_field(spark_connection,"geometry", geometry_schema)
    )
  )
  
  # Return 
  fir_schema

}