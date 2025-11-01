from django.contrib import admin
from django.urls import path
from . import views

urlpatterns = [
    
    path('',views.index,name="index"),
    path("m_index/",views.m_index,name="m_index"),
    path('about/',views.about,name='about'),
    path('contact/',views.contact,name='contact'),
    path('log/',views.log,name='log'),
    path('staff_action/',views.staff_action,name='staff_action'),
    path('lab_action/',views.lab_action,name='lab_action'),
    path('student_action/',views.student_action,name='student_action'),
    path("login_action/",views.login_action,name='login_action'),
    path("logout_view/",views.logout_view,name='logout_view'),
    path("admin_home/",views.admin_home,name='admin_home'),
    path("lab_assistant_home/",views.lab_assistant_home,name='lab_assistant_home'),
    path("student_home/",views.student_home,name='student_home'),
    path("staff_home/",views.staff_home,name='staff_home'),
    path("add_batch/",views.add_batch,name='add_batch'),
    path("staff_list/",views.staff_list,name='staff_list'),
    path("stdelete/",views.stdelete,name='stdelete'),
    path("assisstant_list/",views.assisstant_list,name='assisstant_list'),
    path("adelete/",views.adelete,name='adelete'),
    path("add_semester/",views.add_semester,name='add_semester'),
    path("timeslot/",views.timeslot,name='timeslot'),
    path("student_list/",views.student_list,name='student_list'),
    path("sdelete/",views.sdelete,name='sdelete'),
    path("view_timeslot/",views.view_timeslot,name="view_timeslot"),
    path('request/accept/<int:timeslot_id>/', views.accept_request, name='accept_request'),
    path('request/reject/<int:timeslot_id>/', views.reject_request, name='reject_request'),
    path('request_status/',views.request_status,name='request_status'),
    path('add_computer/',views.add_computer,name='add_computer'),
    path('complaint/',views.complaint,name='complaint'),
    path('view_complaint/',views.view_complaint,name='view_complaint'),
    path('feedback/',views.feedback,name='feedback'),
    path('reply_feedback/',views.reply_feedback,name='reply_feedback'),
    path('profile/',views.profile,name='profile'),
    path('staff_profile/',views.staff_profile,name='staff_profile'),
    path('assisstant_profile/',views.assisstant_profile,name='assisstant_profile'),
    path('student_timeslots/',views.student_timeslots,name='student_timeslots')



]