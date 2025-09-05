import smtplib
from email.message import EmailMessage
def sendmail(to,body,subject):
    server= smtplib.SMTP_SSL('smtp.gmail.com', 465)
    server.login('bapanapalli2001@gmail.com','cdni sauj wvpt vgmt')
    msg=EmailMessage()
    msg['From']='bapanapalli2001@gmail.com'
    msg['To']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    server.close()