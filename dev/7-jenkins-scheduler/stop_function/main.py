import googleapiclient.discovery
import os

def stop_instance(request):
    project = os.environ.get('PROJECT')
    zone = os.environ.get('ZONE')
    instance = os.environ.get('INSTANCE')

    compute = googleapiclient.discovery.build('compute', 'v1')
    compute.instances().stop(project=project, zone=zone, instance=instance).execute()

    return f"Stopped instance {instance} in {zone}"
