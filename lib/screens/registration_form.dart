import 'package:flutter/material.dart';
import 'package:student_app/models/student_model.dart';
import 'package:student_app/screens/success_page.dart';
//LEARNING ABOUT FORMS 
class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  TextEditingController fullnameCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController phoneCtrl = TextEditingController();
  TextEditingController addressCtrl = TextEditingController();
  TextEditingController dateOfBirthCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();



  String selectedCourse = "";
  String selectedGender = "";
  DateTime? selectedDate; //adding question marks means OPTIONAL


  Future<void> pickDate() async{
   final DateTime? pickedDate = await showDatePicker(context: context,
       firstDate: DateTime(1977),
       lastDate: DateTime.now() //getting todays,right now date
   );

    if(pickedDate != null){ //!= IS NOT EQUAL  ,,, == IS EQUAL //null -> empty
      setState(() {
        selectedDate =  pickedDate;
        dateOfBirthCtrl.text = pickedDate.toString();
      });

      print("this is selected date");
      print(selectedDate);
    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
         padding: EdgeInsets.all(20),
        child: Form(
          key:_formKey, // checks the form for missing required fields
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.book,size: 77,),

            const Text(
              'Register as a Student',

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),
            const Text(
              'Please fill in the form to register as a student.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 15),

            const Text(
              'Full Name',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            TextFormField(
              validator:(value){
                if(value == null  || value.trim().isEmpty){
                   return 'Name is required';
                }
                return null;

              },
              controller: fullnameCtrl, // access data being typed on the formfield
              // readOnly: true,//value cannot be changed
              // obscureText: true,//hide text
             // maxLines: 1, //accomodate different lengths of data
              decoration: InputDecoration(
                hintText: "Enter your full name",
                prefixIcon: Icon(Icons.person),
                // suffixIcon: Icon(Icons.exit_to_app)
             border: OutlineInputBorder(borderRadius: BorderRadius.circular(19)

              ),),
            ),
            const SizedBox(height: 10),
            const Text(
              'Email Address',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            TextFormField(
              validator:(value){
                if(value == null  || value.trim().isEmpty){
                  return 'Email is required';
                }
                return null;

              },
              controller: emailCtrl,
              decoration: InputDecoration(
                hintText: "Enter your email",
                prefixIcon: Icon(Icons.mail),

                border: OutlineInputBorder(borderRadius: BorderRadius.circular(19)),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Phone Number',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            TextFormField(
              validator:(value){
                if(value == null  || value.trim().isEmpty){
                  return 'Phone is required';
                }
                return null;

              },
              keyboardType: TextInputType.number,
              controller: phoneCtrl,
              decoration: InputDecoration(
                hintText: "Enter your phone number",
                prefixIcon: Icon(Icons.call),

                border: OutlineInputBorder(borderRadius: BorderRadius.circular(19)),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Select Course',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            DropdownButtonFormField(
                validator:(value){
                  if(value == null  || value.trim().isEmpty){
                    return 'You must select a course';
                  }
                  return null;

                },
                items: [
                  DropdownMenuItem(child: Text("Computer Science"),value:'CS',),
                  DropdownMenuItem(child: Text("Health Science"),value:'HS',),
                  DropdownMenuItem(child: Text("Midwifery"),value:'MF',),


                ],

                onChanged: (value){
                  setState(() {
                    selectedCourse = value!;
                  });

                  print("this is selected course;");
                  print(selectedCourse);

                }),
            const SizedBox(height: 10),
            const Text(
              'Gender',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            FormField<String>(
                validator:(value){
                  if(value == null  || value.trim().isEmpty){
                    return 'You must select a gender';
                  }
                  return null;

                },
                builder: (field){
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Male'),
                          value: 'Male',
                           groupValue: field.value,
                          onChanged: (value) {
                            field.didChange(value);
                        
                            setState(() {
                               selectedGender = value!;
                            });
                            print("selected gender is");
                            print(selectedGender);
                          },
                        
                        ),
                      ),

                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Female'),
                          value: 'Female',
                           groupValue: field.value,
                          onChanged: (value) {
                            field.didChange(value);
                            setState(() {
                               selectedGender = value!;
                            });

                            print("selected gender is");
                            print(selectedGender);

                        
                          },
                        
                        ),
                      ),

                    ],
                  ),



                ],
              );
            }),

            const SizedBox(height: 10),
            const Text(
              'Date of Birth',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(
              validator:(value){
                if(value == null  || value.trim().isEmpty){
                  return 'You must select a DOB';
                }
                return null;

              },
              onTap: pickDate,
              keyboardType: TextInputType.text,
              controller: dateOfBirthCtrl,
              decoration: InputDecoration(
                hintText: "Select your date of birth",
                prefixIcon: Icon(Icons.calendar_month),
                suffixIcon: Icon(Icons.calendar_month),

                border: OutlineInputBorder(borderRadius: BorderRadius.circular(19)),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Home Address',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            TextFormField(
              validator:(value){
                if(value == null  || value.trim().isEmpty){
                  return 'Address is required';
                }
                return null;

              },
              keyboardType: TextInputType.text,
              controller: addressCtrl,
              decoration: InputDecoration(
                hintText: "Enter your address",
                prefixIcon: Icon(Icons.pin_drop),

                border: OutlineInputBorder(borderRadius: BorderRadius.circular(19)),
              ),
            ),

            SizedBox(height: 20,),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async{

                  //CHECK STATE OF OUR FORM

                  if(_formKey.currentState!.validate()) {
                    //Navigate to success page
                 await   Navigator.push(
                        context, MaterialPageRoute(builder: (context) =>
                        SuccessPage(student:
                        Student(
                            fullName: fullnameCtrl.text,
                            email: emailCtrl.text,
                            phone: phoneCtrl.text,
                            course: selectedCourse,
                            gender: selectedGender,
                            dateOfBirth:
                           selectedDate!, //optional - do anull check !
                            address:addressCtrl.text
                        ))));
                  }
                  //clear textfields if succesful
                  fullnameCtrl.clear();
                  emailCtrl.clear();
                  phoneCtrl.clear();
                  addressCtrl.clear();
                  dateOfBirthCtrl.clear();

                  setState(() {
                    selectedCourse= "";
                    selectedGender = "";
                    selectedDate = null;
                  });






                },
                icon: const Icon(Icons.done),
                label: const Text('Register'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),

              ),
            ),
          ],
        ))
        
      )
    );
  }
}
