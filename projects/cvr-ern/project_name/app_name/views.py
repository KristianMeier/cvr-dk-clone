import json
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_GET

# Load the data from the JSON file
with open("data.json", "r") as file:
    api_data = json.load(file)


@csrf_exempt
@require_GET
def index(request):
    return JsonResponse(api_data)
