import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/app_dialog_utils.dart';
import 'package:evently/data/firebase/events_data_base.dart';
import 'package:evently/data/models/category.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../data/models/event.dart';

class EventManagementScreen extends StatefulWidget {
  static const String routeName = '/event_management';
  const EventManagementScreen({super.key});

  @override
  State<EventManagementScreen> createState() => _EventManagementScreenState();
}

class _EventManagementScreenState extends State<EventManagementScreen> {
  Category selectedCategory = Category.categories[0];
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  late AppConfigProvider appConfigProvider;
  DateTime? selectedDate;
  TimeOfDay? currentTime;
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    appConfigProvider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Create Event')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(selectedCategory.imagePath),
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: Category.categories.length,
              child: TabBar(
                indicator: BoxDecoration(),
                dividerHeight: 0,
                labelPadding: EdgeInsets.symmetric(horizontal: 8),
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                onTap: (index) {
                  selectedCategory = Category.categories[index];
                  setState(() {});
                },
                tabs:
                    Category.categories
                        .map(
                          (e) => Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  selectedCategory.id == e.id
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.transparent,
                              border: Border.all(
                                width: 2,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  e.icon,
                                  color:
                                      selectedCategory.id == e.id
                                          ? AppColors.offWhite
                                          : Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  appConfigProvider.isEn()
                                      ? e.nameEn
                                      : e.nameAr,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium!.copyWith(
                                    color:
                                        selectedCategory.id == e.id
                                            ? AppColors.offWhite
                                            : Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
            SizedBox(height: 16),
            Text('Title'),
            SizedBox(height: 8),
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Event Title',
                prefixIcon: Icon(Icons.create),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(color: Color(0xff898F9C)),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text('Description'),
            SizedBox(height: 8),
            TextFormField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Event Description',
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(color: Color(0xff898F9C)),
                ),
              ),
            ),
            SizedBox(height: 16),

            Row(
              children: [
                Icon(
                  Iconsax.calendar_1_outline,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                SizedBox(width: 8),
                Text(
                  'Event Date',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                TextButton(
                  onPressed: () async {
                    DateTime? newSelectedDate = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(Duration(days: 365)),
                    );
                    if (newSelectedDate != null) {
                      selectedDate = newSelectedDate;
                      setState(() {});
                    }
                  },
                  child: Text(
                    selectedDate == null
                        ? 'Choose Date'
                        : DateFormat("dd/MM/yyyy").format(selectedDate!),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Iconsax.timer_1_outline,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                SizedBox(width: 8),
                Text(
                  'Event Time',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                TextButton(
                  onPressed: () async {
                    TimeOfDay? newCurrentTime = await showTimePicker(
                      context: context,
                      initialTime: currentTime ??= TimeOfDay.now(),
                    );
                    if (newCurrentTime != null) {
                      currentTime = newCurrentTime;
                      setState(() {});
                    }
                  },
                  child: Text(
                    currentTime == null
                        ? 'Choose Time'
                        : currentTime!.format(context),
                  ),
                ),
              ],
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  if (selectedDate == null) {
                    AppDialogUtils.showMessageDialog(
                      context,
                      title: 'invalid date',
                      message: 'please select event date',
                      posActionTitle: 'ok',
                    );
                    return;
                  }
                }
                if (currentTime == null) {
                  AppDialogUtils.showMessageDialog(
                    context,
                    title: 'invalid time',
                    message: 'please select event time',
                    posActionTitle: 'ok',
                  );
                  return;
                }
                AppDialogUtils.showMessageDialog(
                  context,
                  message: 'are you sure you want create this event',
                  posActionTitle: 'Confirm',
                  negActionTitle: 'cancel',
                  posAction: () async{
                    AppDialogUtils.showLoadingDialog(context, "creating event ..  ");
                    try {
                    await  EventsDatabase.createEvent(
                        Event(
                          title: titleController.text,
                          description: descriptionController.text,
                          date: selectedDate!.millisecondsSinceEpoch,
                          time:
                          DateTime(
                            00,
                            00,
                            00,
                            currentTime!.hour,
                            currentTime!.minute,
                            00,
                          ).millisecondsSinceEpoch,
                          categoryId: selectedCategory.id,
                        ),
                      );
                    Navigator.pop(context);
                    Navigator.pop(context);
                    } catch (e) {
                      print(e);
                      Navigator.pop(context);
                      AppDialogUtils.showMessageDialog(context,message:  e.toString(), posActionTitle: 'try again');

                    }
                  },
                );

              },
              child: Text('Create Event'),
            ),
          ],
        ),
      ),
    );
  }
}
