from django.http import JsonResponse
import json


def api_data(request):
    with open("data/data.json") as json_file:
        data = json.load(json_file)

    return JsonResponse(data)
