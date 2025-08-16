from django.db import models


class SKU(models.Model):
    name = models.CharField(max_length=100)
    uid = models.CharField(max_length=100)

    def __str__(self):
        return self.name
