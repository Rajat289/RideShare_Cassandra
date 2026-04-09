
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, count

def analyze_driver_supply():
    
    print("Initializing Spark Session...")
    spark = SparkSession.builder \
        .appName("RideShare_Analytics") \
        .config("spark.cassandra.connection.host", "127.0.0.1") \
        .config("spark.cassandra.connection.port", "9042") \
        .getOrCreate()

    
    print("Fetching real-time driver data from Cassandra...")
    drivers_df = spark.read \
        .format("org.apache.spark.sql.cassandra") \
        .options(table="active_drivers_by_city", keyspace="rideshare") \
        .load()

   
    print("\n--- Supply Analysis by City ---")
    supply_metrics = drivers_df.groupBy("city", "status") \
        .agg(count("driver_id").alias("total_drivers")) \
        .orderBy("city", "status")

    
    supply_metrics.show()

   
    available_nagpur = supply_metrics.filter(
        (col("city") == "Nagpur") & (col("status") == "AVAILABLE")
    ).select("total_drivers").collect()

    if available_nagpur:
        available_count = available_nagpur[0]["total_drivers"]
        if available_count < 5:
            print("⚠️ SURGE PRICING TRIGGERED FOR NAGPUR: Low driver availability.")
        else:
            print("✅ Normal pricing in Nagpur. Supply is adequate.")
    else:
        print("⚠️ SURGE PRICING TRIGGERED FOR NAGPUR: 0 drivers available.")

    spark.stop()

if __name__ == "__main__":
    analyze_driver_supply()