FROM defectdojo/defectdojo-django:3.6.0
EXPOSE 8080
ENTRYPOINT ["/wait-for-it.sh","defectdojo-postgres:5432","-t","30","--","/entrypoint-celery-worker.sh"]
