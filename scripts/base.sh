user=${DB_USER:-"ott"}
pass=${DB_PASS:-"ott"}
def_db=${DB_DEF:-"postgres"}
db=${DB_NAME:-"ott"}
osm_db=${DB_OSM:-"osm"}
db_url="postgresql://$user:$pass@127.0.0.1:5432"

docker_exe="docker exec -i -u $def_db"
psql_term=${psql:-"$docker_exe -it db psql"}
psql_ott=${psql:-"$docker_exe -e PGUSER=$user -e PGPASSWORD=$pass db psql"}
psql=${psql:-"$docker_exe db psql"}
pg_isready=${pg_isready:-"$docker_exe db pg_isready"}
pg_restore=${pg_restore:-"$docker_exe db pg_restore"}
pg_dump=${pg_dump:-"$docker_exe db pg_dump"}

pg_shp=${pg_shp:-"docker compose -f $HOME/db/docker-compose.yml run --rm --no-deps -T pg-tools sh -c"}

pg_data_dir="geo-db-data"


# creates a clean / postgres data directory in the geo project (done so docker doesn't make it root)
# note: cd into the root of this project to delete the pg data dir
function new_db_dir() {
  new_dir=${1:-"TRUE"}
  date=$(date '+%Y%m%d')

  if [ "$new_dir" == "TRUE" ]; then
    echo "create new dir: $PWD/new_db_dir"
    mv $pg_data_dir "${pg_data_dir}_${date}" > /dev/null 2>&1
    rm -rf $pg_data_dir > /dev/null 2>&1
  fi
  mkdir -p  $pg_data_dir/18/main
  chmod 775 $pg_data_dir
  chmod 775 $pg_data_dir/*
  chmod 775 $pg_data_dir/*/*
}
