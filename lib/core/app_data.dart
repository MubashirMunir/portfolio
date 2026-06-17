import 'package:flutter/material.dart';

import '../models/navigation_item.dart';
import '../models/process_step_item.dart';
import '../models/project_item.dart';
import '../models/service_item.dart';
import '../models/stat_item.dart';
import '../models/testimonial_item.dart';
import 'app_strings.dart';

class AppData {
  static const String name = AppStrings.name;
  static const String role = AppStrings.role;
  static const String location = AppStrings.location;
  static const String email = AppStrings.email;
  static const String phone = AppStrings.phone;
  static const String github = AppStrings.github;
  static const String linkedin = AppStrings.linkedin;
  static const String calendly = AppStrings.calendly;
  static const String heroTitle = AppStrings.heroTitle;
  static const String heroDescription = AppStrings.heroDescription;

  static const List<NavigationItem> navigationItems = [
    NavigationItem(title: AppStrings.navHome, sectionKey: AppStrings.sectionHome),
    NavigationItem(title: AppStrings.navServices, sectionKey: AppStrings.sectionServices),
    NavigationItem(title: AppStrings.navProjects, sectionKey: AppStrings.sectionProjects),
    NavigationItem(title: AppStrings.navStack, sectionKey: AppStrings.sectionStack),
    NavigationItem(title: AppStrings.navProcess, sectionKey: AppStrings.sectionProcess),
    NavigationItem(title: AppStrings.navContact, sectionKey: AppStrings.sectionContact),
  ];

  static const List<StatItem> stats = [
    StatItem(value: AppStrings.statExperienceValue, label: AppStrings.statExperienceLabel),
    StatItem(value: AppStrings.statScreensValue, label: AppStrings.statScreensLabel),
    StatItem(value: AppStrings.statSaasValue, label: AppStrings.statSaasLabel),
    StatItem(value: AppStrings.statResponsiveValue, label: AppStrings.statResponsiveLabel),
  ];

  static const List<ServiceItem> services = [
    ServiceItem(
      icon: Icons.phone_iphone_rounded,
      title: AppStrings.serviceMobileTitle,
      description: AppStrings.serviceMobileDescription,
      highlights: [AppStrings.serviceMobileHighlightOne, AppStrings.serviceMobileHighlightTwo, AppStrings.serviceMobileHighlightThree],
    ),
    ServiceItem(
      icon: Icons.web_rounded,
      title: AppStrings.serviceWebTitle,
      description: AppStrings.serviceWebDescription,
      highlights: [AppStrings.serviceWebHighlightOne, AppStrings.serviceWebHighlightTwo, AppStrings.serviceWebHighlightThree],
    ),
    ServiceItem(
      icon: Icons.hub_rounded,
      title: AppStrings.serviceSaasTitle,
      description: AppStrings.serviceSaasDescription,
      highlights: [AppStrings.serviceSaasHighlightOne, AppStrings.serviceSaasHighlightTwo, AppStrings.serviceSaasHighlightThree],
    ),
    ServiceItem(
      icon: Icons.auto_awesome_rounded,
      title: AppStrings.serviceUiTitle,
      description: AppStrings.serviceUiDescription,
      highlights: [AppStrings.serviceUiHighlightOne, AppStrings.serviceUiHighlightTwo, AppStrings.serviceUiHighlightThree],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      icon: Icons.business_center_rounded,
      title: AppStrings.projectErpTitle,
      category: AppStrings.projectErpCategory,
      description: AppStrings.projectErpDescription,
      tags: [AppStrings.projectErpTagOne, AppStrings.projectErpTagTwo, AppStrings.projectErpTagThree, AppStrings.projectErpTagFour],
    ),
    ProjectItem(
      icon: Icons.forum_rounded,
      title: AppStrings.projectCrmTitle,
      category: AppStrings.projectCrmCategory,
      description: AppStrings.projectCrmDescription,
      tags: [AppStrings.projectCrmTagOne, AppStrings.projectCrmTagTwo, AppStrings.projectCrmTagThree, AppStrings.projectCrmTagFour],
    ),
    ProjectItem(
      icon: Icons.delivery_dining_rounded,
      title: AppStrings.projectDeliveryTitle,
      category: AppStrings.projectDeliveryCategory,
      description: AppStrings.projectDeliveryDescription,
      tags: [AppStrings.projectDeliveryTagOne, AppStrings.projectDeliveryTagTwo, AppStrings.projectDeliveryTagThree, AppStrings.projectDeliveryTagFour],
    ),
  ];

  static const List<String> skills = [
    AppStrings.skillFlutter,
    AppStrings.skillFlutterWeb,
    // AppStrings.skillGetX,
    AppStrings.skillRestApis,
    AppStrings.skillFirebase,
    AppStrings.skillSupabase,
    AppStrings.skillNode,
    AppStrings.mvvm,
    AppStrings.maps,
    AppStrings.reactNative,
    // AppStrings.skillPostgreSql,
    AppStrings.skillCleanArchitecture,
    AppStrings.skillResponsiveUi,
    AppStrings.skillAnimations,
    AppStrings.skillPayments,
    AppStrings.skillNotifications,
    AppStrings.skillSaasDashboards,
    AppStrings.skillCrmErpModules,
    AppStrings.shopify,
  ];

  static const List<ProcessStepItem> processSteps = [
    ProcessStepItem(number: AppStrings.processStrategyNumber, title: AppStrings.processStrategyTitle, description: AppStrings.processStrategyDescription),
    ProcessStepItem(number: AppStrings.processUiNumber, title: AppStrings.processUiTitle, description: AppStrings.processUiDescription),
    ProcessStepItem(number: AppStrings.processIntegrationNumber, title: AppStrings.processIntegrationTitle, description: AppStrings.processIntegrationDescription),
    ProcessStepItem(number: AppStrings.processLaunchNumber, title: AppStrings.processLaunchTitle, description: AppStrings.processLaunchDescription),
  ];

  static const List<TestimonialItem> testimonials = [
    TestimonialItem(quote: AppStrings.testimonialOneQuote, name: AppStrings.testimonialOneName, role: AppStrings.testimonialOneRole),
    TestimonialItem(quote: AppStrings.testimonialTwoQuote, name: AppStrings.testimonialTwoName, role: AppStrings.testimonialTwoRole),
  ];
}
