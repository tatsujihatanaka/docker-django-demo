from django.contrib import admin
from django.urls import path
from .views import hello_world  # さっき作った views.py から読み込む

urlpatterns = [
    path('admin/', admin.site.urls),
    path('hello/', hello_world),  # /hello/ というURLを割り当てる
]