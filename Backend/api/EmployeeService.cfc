component output="false" {

  //!< Get all employees
  remote any function getEmployees() returnformat="json" httpmethod="GET" {

    var qEmployees = queryExecute("
      SELECT
        ID,
        FirstName,
        LastName,
        Role,
        Email,
        Phone,
        Department,
        JoinDate,
        CreatedAt
      FROM EMPLOYEE
      ORDER BY ID
    ", {}, {datasource="teamDirectory"});

    // Transform query result into an array of structs
    var result = [];
    for (var row in qEmployees) {
      arrayAppend(result, {
        "id"         = row.ID,
        "firstName"  = row.FirstName,
        "lastName"   = row.LastName,
        "role"       = row.Role,
        "email"      = row.Email,
        "phone"      = row.Phone,
        "department" = row.Department,
        "joinDate"   = row.JoinDate,
        "createdAt"  = row.CreatedAt
      });
    }

    return result;
  }


  //!< Search employees by FirstName / LastName
  remote any function searchEmployees(required string q) returnformat="json" httpmethod="GET" {

    // Query parameters for search
    var params = {
      search = { 
          value = "%" & arguments.q & "%", cfsqltype = "cf_sql_varchar" 
        }
    };

    var qEmployees = queryExecute("
      SELECT
        ID,
        FirstName,
        LastName,
        Role,
        Email,
        Phone,
        Department,
        JoinDate,
        CreatedAt
      FROM EMPLOYEE
      WHERE FirstName LIKE :search OR LastName LIKE :search
      ORDER BY ID
    ", params, { datasource: "teamDirectory" });

    // Transform query result into an array of structs
    var result = [];
    for (var row in qEmployees) {
      arrayAppend(result, {
        "id"         = row.ID,
        "firstName"  = row.FirstName,
        "lastName"   = row.LastName,
        "role"       = row.Role,
        "email"      = row.Email,
        "phone"      = row.Phone,
        "department" = row.Department,
        "joinDate"   = row.JoinDate,
        "createdAt"  = row.CreatedAt
      });
    }

    return result;
  }

}
