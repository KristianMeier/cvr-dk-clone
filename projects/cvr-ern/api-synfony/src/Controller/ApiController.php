<?php

namespace App\Controller;

use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\Routing\Annotation\Route;

class ApiController
{
    /**
     * @Route("/", methods={"GET"}, name="api_index")
     */
    public function index(): JsonResponse
    {
        $apiData = file_get_contents(__DIR__ . '/../../public/apiData.json');
        return new JsonResponse($apiData, 200, [], true);
    }
}
