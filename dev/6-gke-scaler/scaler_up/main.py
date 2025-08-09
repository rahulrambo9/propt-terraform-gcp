import os
from google.auth.transport.requests import Request
from google.auth import default
from googleapiclient.discovery import build

def scale_gke_node_pool(request):
    project_id = os.environ.get("PROJECT_ID")
    location = os.environ.get("LOCATION")
    cluster_id = os.environ.get("CLUSTER_ID")
    node_pool_id = os.environ.get("NODE_POOL_ID")
    target_size = int(os.environ.get("TARGET_SIZE", 1))

    credentials, _ = default(scopes=["https://www.googleapis.com/auth/cloud-platform"])
    if credentials.expired and credentials.refresh_token:
        credentials.refresh(Request())

    service = build("container", "v1", credentials=credentials)
    name = f"projects/{project_id}/locations/{location}/clusters/{cluster_id}/nodePools/{node_pool_id}"
    request_body = {"nodeCount": target_size}

    request = service.projects().locations().clusters().nodePools().setSize(
        name=name, body=request_body
    )
    response = request.execute()

    return f"Scaled node pool to {target_size} nodes."