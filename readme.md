```docker run --name postgres-db -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres```


```docker exec -it postgres-db psql -U postgres```

