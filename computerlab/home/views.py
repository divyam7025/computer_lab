from django.shortcuts import render,redirect
from .models import *
from django.db.models import Q
from django.contrib import messages
from datetime import date,datetime,timedelta
from django.contrib.auth import authenticate
from django.utils.timezone import now
from django.contrib.auth import logout
from django.utils import timezone






# Create your views here.
def index(request):
    return render(request,'index.html')
def m_index(request):
    return render(request,'master/m_index.html')
def about(request):    return render(request,'about.html')
def contact(request):
    return render(request,'contact.html')
def log(request):
    return render(request,'login.html')


def login_action(request):
    if request.method == 'POST':
        u = request.POST.get("username")
        p = request.POST.get("password")
        
        obj = authenticate(username=u, password=p)
        
        if obj is not None:
            if obj.is_superuser:
                request.session['aname'] = u
                request.session['slogid'] = obj.id
                return redirect('admin_home') 
            else:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log')  
        else:
            try:
                obj1 = Login.objects.get(username=u, password=p)

                if obj1.Usertype == "LabAssisstant":
                    request.session['lname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('lab_assistant_home') 

                elif obj1.Usertype == "Staff":
                    request.session['stname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('staff_home') 
                
                elif obj1.Usertype == "Student":
                    request.session['sname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('student_home') 


                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log') 
            except Login.DoesNotExist:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log') 

    return render(request, 'login.html')





def staff_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }
        
        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "Staff"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = StaffRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone_number")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.save()
            
            messages.add_message(request, messages.INFO, 'Staff registered successfully.')
            return redirect('staff_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('staff_action')
    return render(request, 'master/staff_reg.html')



def lab_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }
        
        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "LabAssisstant"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = LabRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone_number")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.save()
            
            messages.add_message(request, messages.INFO, 'Lab Assisstant registered successfully.')
            return redirect('lab_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('lab_action')
    return render(request, 'master/assisstant_reg.html')


from django.contrib.auth.hashers import make_password

def student_action(request):
    if request.method == 'POST':
        batch_id = request.POST.get("batch")  # Get batch ID
        semester_id = request.POST.get("semester")  # Get semester ID
        username = request.POST.get("username")

        # Check if batch and semester exist
        b = Batch.objects.filter(batch_id=batch_id).first()
        sem = Semester.objects.filter(semester_id=semester_id).first()

        # Check if username exists
        if Login.objects.filter(username=username).exists():
            messages.error(request, 'Username already exists. Registration failed.')
            return redirect('student_action')

        # Use plain password (Not hashed)
        password = request.POST.get("password")  # Directly use the password from the form

        # Create login entry with plain text password
        tbl1 = Login.objects.create(
            username=username,
            password=password,  # Store plain text password
            Usertype="Student"
        )

        # Create student record without batch_name
        StudentRegister.objects.create(
            login=tbl1,
            Name=request.POST.get("name"),
            phone_number=request.POST.get("phone"),
            Email=request.POST.get("email"),
            Address=request.POST.get("address"),
            batch=b,  # Use the Batch object instead of batch_name
            semester=sem
        )

        messages.success(request, 'Student registered successfully.')
        return redirect('student_action')

    # Fetch batches and their names based on existing data
    batches = Batch.objects.all()
    # Fetch batch names and their IDs
    bnames = Batch.objects.values('batch_id', 'name').distinct()  # Fetch unique batch IDs and names
    semesters = Semester.objects.all()

    return render(request, 'staff/student_reg.html', {
        'batches': batches,   # All batches for the academic year dropdown
        'bnames': bnames,     # Batch names for filtering in batch name dropdown
        'semesters': semesters  # All semesters for semester dropdown
    })   



def student_list(request):
    data=StudentRegister.objects.all()
    return render(request,'staff/student_list.html',{'data':data})


def sdelete(request):
    obj = StudentRegister.objects.get(student_id=request.GET.get('student_id'))
    obj.delete()
    return redirect('student_list')  

    
def logout_view(request):
    logout(request)  
    request.session.delete()
    return redirect('log') 

def admin_home(request):
    if 'aname' in request.session:
        return render(request, 'Master/m_index.html')
    else:
        return redirect('log')


def lab_assistant_home(request):
    if 'lname' in request.session:
        try:
            data = LabRegister.objects.get(login_id=request.session['slogid'])
            request.session['assisstant_id'] = data.assisstant_id
            return render(request, 'lab_assisstant/index.html')
        except LabRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Lab Assistant not found.')
            return redirect('log')
    else:
        return redirect('log')


def student_home(request):
    if 'sname' in request.session:
        try:
            data = StudentRegister.objects.get(login_id=request.session['slogid'])
            request.session['student_id'] = data.student_id
            return render(request, 'student/index.html')
        except StudentRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Student not found.')
            return redirect('log')
    else:
        return redirect('log')


def staff_home(request):
    if 'stname' in request.session:
        try:
            data = StaffRegister.objects.get(login_id=request.session['slogid'])
            request.session['staff_id'] = data.staff_id
            return render(request, 'staff/index.html')
        except StaffRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Staff not found.')
            return redirect('log')
    else:
        return redirect('log')




        
def add_batch(request):
    if request.method == "POST":
        obj = Batch()
        obj.name = request.POST['name']
        obj.academic_year = request.POST['academic_year']
        obj.save()
        messages.add_message(request, messages.INFO, 'Batch added successfully.')
        return redirect('add_batch') 


    if request.method == "GET" and request.GET.get('batch_id'):
        batch_id = request.GET.get('batch_id')
        try:
            obj = Batch.objects.get(batch_id=batch_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'Batch deleted successfully.')
        except Batch.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'Batch not found.') 
    
    batches = Batch.objects.all()
    return render(request, 'master/add_batch.html', {'batches': batches})

def staff_list(request):
    data=StaffRegister.objects.all()
    return render(request,'master/staff_list.html',{'data':data})
def stdelete(request):
    obj = StaffRegister.objects.get(staff_id=request.GET.get('staff_id'))
    obj.delete()
    return redirect('staff_list')   


def assisstant_list(request):
    data=LabRegister.objects.all()
    return render(request,'master/assisstant_list.html',{'data':data})
def adelete(request):
    obj = LabRegister.objects.get(assisstant_id=request.GET.get('assissstant_id'))
    obj.delete()
    return redirect('assisstant_list')   


def add_semester(request):
    if request.method == "POST":
        obj = Semester()
        obj.semester_number = request.POST['semester']
        academic_year = request.POST['batch']
        
        
        batches = Batch.objects.filter(academic_year=academic_year)
        
        if batches.exists():
            
            obj.batch = batches.first() 
            
            
            for batch in batches:
                obj = Semester()
                obj.semester_number = request.POST['semester']
                obj.batch = batch
                obj.save()
              
                pass

        else:
            messages.add_message(request, messages.ERROR, 'No batches found for this academic year.')
            return redirect('add_semester')
        
        obj.save()
        return redirect('add_semester')
    
    if request.method == "GET" and request.GET.get('semester_id'):
        semester_id = request.GET.get('semester_id')
        try:
            obj = Semester.objects.get(semester_id=semester_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'Semester deleted successfully.')
        except Semester.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'Semester not found.') 
    
    semesters = Semester.objects.all()
    batches = Batch.objects.all()
    return render(request, 'master/add_semester.html', {'batches': batches, 'semesters': semesters})


 
    
    from django.utils import timezone

def timeslot(request):
    if request.method == "POST":
        obj = Timeslot()
        obj.date = request.POST['date']
        obj.start_time = request.POST['start']
        obj.end_time = request.POST['end']
        batch_id = request.POST['batch']
        batch_name=request.POST['batch_name']
        semester_id = request.POST['semester']
        obj.batch = Batch.objects.get(batch_id=batch_id)  
        obj.semester = Semester.objects.get(semester_id=semester_id) 
        obj.bname=Batch.objects.get(name=batch_name)
        obj.save()
        return redirect('timeslot')
    
    # Automatically delete expired timeslots
    current_date = timezone.now().date()
    Timeslot.objects.filter(date__lt=current_date).delete()

    # Fetch all available timeslots
   
    batches = Batch.objects.all()
    semesters=Semester.objects.all()
    bnames=Batch.objects.all()
    return render(request, 'staff/timeslot.html', {'batches': batches,'semesters':semesters,'bnames':bnames})



from django.shortcuts import render, redirect
from django.contrib import messages
from .models import Timeslot


def view_timeslot(request):
    timeslots = Timeslot.objects.all()
    return render(request, 'lab_assisstant/view_timeslot.html', {'timeslots': timeslots})


def accept_request(request, timeslot_id):
    obj = Timeslot.objects.get(timeslot_id=timeslot_id)

    if request.method == "POST":
        obj.status = "Accepted"  
        obj.save()

       
        messages.success(request, "Timeslot accepted successfully.")
        
        
        return redirect('view_timeslot')  

   
    messages.error(request, "Invalid request method.")
    return redirect('view_timeslot')  


def reject_request(request, timeslot_id):
    obj = Timeslot.objects.get(timeslot_id=timeslot_id)

    if request.method == "POST":
        obj.status = "Rejected"  
        obj.save()

        messages.success(request, "Timeslot rejected successfully.")
        
        
        return redirect('view_timeslot')  

    
    messages.error(request, "Invalid request method.")
    return redirect('view_timeslot')  

def request_status(request):
    timeslots = Timeslot.objects.all()
    return render(request, 'staff/timeslot_status.html', {'timeslots': timeslots})


def add_computer(request):
    if request.method == "POST":
        obj = Computer()
        obj.brand = request.POST['brand']
        obj.model_number = request.POST['model_number']
        obj.save()
        messages.add_message(request, messages.INFO, 'computer added successfully.')
        return redirect('add_computer') 


    if request.method == "GET" and request.GET.get('computer_id'):
        computer_id = request.GET.get('computer_id')
        try:
            obj = Computer.objects.get(computer_id=computer_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'computer deleted successfully.')
        except Batch.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'computer not found.') 
    
    computers = Computer.objects.all()
    return render(request, 'lab_assisstant/add_computer.html', {'computers': computers})



def complaint(request):
    if 'lname' not in request.session:
        return redirect('log') 
    try:
        lab = LabRegister.objects.get(login_id=request.session['slogid'])
    except LabRegister.DoesNotExist:
        messages.error(request, "Lab assistant not found.")
        return redirect('log')

    if request.method == 'POST':
        complaint_text = request.POST.get("complaint")
        subject_text = request.POST.get("subject")
        if complaint_text:
            Complaint.objects.create(
             complaint=complaint_text,  
             lab_assistant=lab,         
             subject=subject_text,   
             replay=None                
)
            messages.success(request, 'complaint submitted successfully!')
            return redirect('complaint') 
        else:
            messages.error(request, 'complaint cannot be empty!')

    data = Complaint.objects.filter(lab_assistant=lab)
    return render(request, 'lab_assisstant/complaint.html', {'data': data})


def view_complaint(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            complaint_id = request.POST.get('complaint_id')
            replay = request.POST.get('replay')
            
            Complaint.objects.filter(complaint_id=complaint_id).update(replay=replay)
            messages.success(request, 'Replay submitted successfully.')
            return redirect('view_complaint') 
            
        else:
            data = Complaint.objects.all() 
            return render(request, 'master/view_complaint.html', {'data': data})
    else:
        return redirect('lab_assistant_home')


def feedback(request):
    if 'sname' not in request.session:
        return redirect('log') 
    try:
        student = StudentRegister.objects.get(login_id=request.session['slogid'])
    except StudentRegister.DoesNotExist:
        messages.error(request, "Student not found.")
        return redirect('log')

    if request.method == 'POST':
        feedback_text = request.POST.get("feedback")
        if feedback_text:
            Feedback.objects.create(
                feedback=feedback_text,
                date=now(),
                student=student
            )
            messages.success(request, 'Feedback submitted successfully!')
            return redirect('feedback')  
        else:
            messages.error(request, 'Feedback cannot be empty!')

    data = Feedback.objects.filter(student=student).order_by('-date') 
    return render(request, 'student/feedback.html', {'data': data})

def reply_feedback(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            feedback_id = request.POST.get('feedback_id')
            reply = request.POST.get('reply')
            
            Feedback.objects.filter(feedback_id=feedback_id).update(reply=reply)
            messages.success(request, 'Reply submitted successfully.')
            return redirect('reply_feedback') 
            
        else:
            data = Feedback.objects.all() 
            return render(request, 'master/replay_feedback.html', {'data': data})
    else:
        return redirect('student_home')
    

def profile(request):
    if 'sname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = StudentRegister.objects.get(student_id=request.POST.get("student"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('profile')
        except StudentRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('profile')

    data = StudentRegister.objects.get(student_id=request.session['student_id'])
    return render(request,'student/student_profile.html', {"data": data})    

def staff_profile(request):
    if 'stname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = StaffRegister.objects.get(staff_id=request.POST.get("staff"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('staff_profile')
        except StudentRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('staff_profile')

    data = StaffRegister.objects.get(staff_id=request.session['staff_id'])
    return render(request,'staff/staff_profile.html', {"data": data})    

def assisstant_profile(request):
    if 'lname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = LabRegister.objects.get(assisstant_id=request.POST.get("assisstant"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('assisstant_profile')
        except StudentRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('assisstant_profile')

    data = LabRegister.objects.get(assisstant_id=request.session['assisstant_id'])
    return render(request,'lab_assisstant/lab_profile.html', {"data": data})    



def student_timeslots(request):
    if 'sname' not in request.session:
        return redirect('log')  # Assuming 'log' is the name of your login view

    try:
        student = StudentRegister.objects.get(login_id=request.session['slogid'])

        # Safely access batch and semester
        batch = student.batch
        semester = student.semester

        # Query the Timeslot data based on batch and semester
        timeslots = Timeslot.objects.filter(batch=batch, semester=semester)

        return render(request, 'student/class.html', {'data': timeslots})

    except StudentRegister.DoesNotExist:
        # Handle case where StudentRegister with that login_id doesn't exist
        return render(request, 'error.html', {'message': 'Student not found.'})
    except AttributeError:
        # Handle case where student doesn't have batch or semester
        return render(request, 'error.html', {'message': 'Student does not have batch or semester information.'})