from django.db import models

# Create your models here.
class Login(models.Model):
    login_id=models.AutoField(primary_key=True)
    username=models.CharField(max_length=50)
    password=models.TextField()
    Usertype=models.CharField(max_length=50)

    
class LabRegister(models.Model):
    assisstant_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()


class StaffRegister(models.Model):
    staff_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()


class Batch(models.Model):
    batch_id=models.AutoField(primary_key=True)
    name = models.CharField(max_length=255, unique=True)
    academic_year = models.CharField(max_length=9)

class Semester(models.Model):
    semester_id=models.AutoField(primary_key=True)
    batch = models.ForeignKey(Batch, on_delete=models.CASCADE)
    semester_number = models.IntegerField()    


class StudentRegister(models.Model):
    student_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    batch = models.ForeignKey(Batch, on_delete=models.CASCADE,null=True)
    semester = models.ForeignKey(Semester, on_delete=models.CASCADE,null=True)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()    

class Timeslot(models.Model):
    timeslot_id=models.AutoField(primary_key=True)
    batch = models.ForeignKey(Batch, on_delete=models.CASCADE )
    semester = models.ForeignKey(Semester, on_delete=models.CASCADE)
    start_time = models.TimeField(null=True)
    end_time = models.TimeField(null=True)
    date = models.DateField()
    status = models.CharField(
        max_length=10,  
        default='pending'
    )
class Computer(models.Model):
    computer_id=models.AutoField(primary_key=True)    
    brand = models.CharField(max_length=100)
    model_number = models.IntegerField()

class Complaint(models.Model):
    complaint_id=models.AutoField(primary_key=True)
    lab_assistant= models.ForeignKey(LabRegister, on_delete=models.CASCADE,null=True) 
    subject=models.CharField(max_length=100)
    complaint=models.TextField()
    replay=models.TextField(null=True)  

class Feedback(models.Model):
    feedback_id = models.AutoField(primary_key=True)
    student = models.ForeignKey(StudentRegister, on_delete=models.CASCADE,null=True)
    date = models.DateTimeField(auto_now_add=True)
    feedback = models.TextField(null=True)
    reply = models.TextField(null=True, blank=True)
    