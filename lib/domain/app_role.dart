enum AppRole { owner, manager, pumpOperator }

enum AppPermission {
  manageTanks,
  manageCalibration,
  manageDipReadings,
  manageManagerAccounts,
}

class AppRolePermissions {
  static bool allows(AppRole role, AppPermission permission) =>
      switch (permission) {
        AppPermission.manageTanks ||
        AppPermission.manageCalibration ||
        AppPermission.manageDipReadings =>
          role == AppRole.owner || role == AppRole.manager,
        AppPermission.manageManagerAccounts => role == AppRole.owner,
      };
}
