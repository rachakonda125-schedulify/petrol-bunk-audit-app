enum AppRole { owner, manager, accountant, pumpOperator }

enum AppPermission {
  manageTanks,
  manageCalibration,
  manageDipReadings,
  manageManagerAccounts,
  manageProductPrices,
  manageNozzleProductMapping,
  recordNozzleReadings,
  correctDipReadings,
  viewDipReadings,
  viewProductPrices,
  managePumpOperatorAccounts,
  viewPumpOperatorAccounts,
  manageShifts,
  linkLegacyShiftOperators,
  manageEmployees,
  recordPaymentHandover,
  correctPaymentHandover,
  manageDutyLess,
  manageSalary,
  manageStock,
  viewReports,
}

class AppRolePermissions {
  static bool allows(AppRole role, AppPermission permission) =>
      switch (permission) {
        AppPermission.manageTanks ||
        AppPermission.manageShifts ||
        AppPermission.manageEmployees ||
        AppPermission.manageCalibration ||
        AppPermission.manageProductPrices ||
        AppPermission.correctDipReadings =>
          role == AppRole.owner || role == AppRole.manager,
        AppPermission.manageManagerAccounts => role == AppRole.owner,
        AppPermission.managePumpOperatorAccounts => role == AppRole.owner,
        AppPermission.viewPumpOperatorAccounts =>
          role == AppRole.owner || role == AppRole.manager,
        AppPermission.manageNozzleProductMapping => role == AppRole.owner,
        AppPermission.linkLegacyShiftOperators =>
          role == AppRole.owner || role == AppRole.manager,
        AppPermission.manageDipReadings => role == AppRole.accountant,
        AppPermission.recordNozzleReadings =>
          role == AppRole.pumpOperator || role == AppRole.accountant,
        AppPermission.recordPaymentHandover ||
        AppPermission.correctPaymentHandover ||
        AppPermission.manageDutyLess =>
          role == AppRole.owner ||
              role == AppRole.manager ||
              role == AppRole.accountant,
        AppPermission.manageSalary || AppPermission.manageStock =>
          role == AppRole.owner || role == AppRole.manager,
        AppPermission.viewReports =>
          role == AppRole.owner ||
              role == AppRole.manager ||
              role == AppRole.accountant,
        AppPermission.viewDipReadings =>
          role == AppRole.owner ||
              role == AppRole.manager ||
              role == AppRole.accountant,
        AppPermission.viewProductPrices => true,
      };
}
