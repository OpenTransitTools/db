#
# (re)start postgis
#
REDIR=`dirname $0`
. $REDIR/base.sh

MK_NEW_DATA_DIR=${1:-"TRUE"}
NO_PRUNE=${2:-"TRUE"}
DB_LOG=${3:-"log.out"}

date

# (re)start postgis
cd $REDIR/../
echo "-> $PWD (should be in the db repo directory)"
docker compose down
sleep 2

if [ $NO_PRUNE != "TRUE" ]; then
  cmd="docker system prune -a -f"
  echo $cmd
  eval $cmd
  sleep 2
fi

new_db_dir "$MK_NEW_DATA_DIR"
docker compose up -d $build >> $DB_LOG 2>&1
