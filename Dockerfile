# Use the official PostgreSQL base image (choose version as needed)
FROM postgres:18

# Install git so we can clone the repo
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Set environment variables for PostgreSQL
# These will be used by the container to initialize the database
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=trip_db_password
ENV POSTGRES_DB=trip_db

# Clone your GitHub repo that contains SQL DDL file(s)
# Replace with your actual repo URL
RUN git clone https://github.com/minhkhai2005/trips-uit-go.git
RUN cd trips-uit-go
WORKDIR /trips-uit-go

# Copy the SQL files into the Docker init directory
# Any .sql or .sh files placed in /docker-entrypoint-initdb.d
# will be automatically executed during first container startup
RUN cp '/trips-uit-go/trip_service.pgsql' /docker-entrypoint-initdb.d/

# Expose PostgreSQL default port
EXPOSE 5432