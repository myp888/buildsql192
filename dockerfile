# Use the official Microsoft SQL Server 2019 image (default developer)
FROM mcr.microsoft.com/mssql/server:2019-latest 

# Default environment variables (can be overridden at runtime)
ENV ACCEPT_EULA=Y
ENV MSSQL_PID=Developer
# use run or env of the password ENV SA_PASSWORD=YourStrong@Passw0rd

# Expose SQL Server port
EXPOSE 1433

# Declare volume for SQL data files
VOLUME ["/var/opt/mssql"]

# Default command (no custom entrypoint)
CMD ["/opt/mssql/bin/sqlservr"]

# use docker build -t gsfpcsql2019 .
# use docker run -d --name scadasql2019 -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=Strong@Passw0rd" -p 1433:1433 -v sql2019data:/var/opt/mssql gsfpcsql2019 
# or use docker-compose up -d

