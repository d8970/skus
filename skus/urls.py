from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import SKUViewSet

router = DefaultRouter()
router.register(r"", SKUViewSet, basename="sku")

urlpatterns = [path("", include(router.urls))]
