import "./styles/style.css";

export default function EmployeeTable({ employees }) {
  return (
    <div className="tableWrap">
      <table className="table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Role</th>
            <th>Department</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Join Date</th>
          </tr>
        </thead>

        <tbody>
          {employees.map((e) => (
            <tr key={e.id}>
              <td>{e.id}</td>
              <td>{e.firstName} {e.lastName}</td>
              <td>{e.role}</td>
              <td>{e.department || "-"}</td>
              <td>{e.email}</td>
              <td>{e.phone}</td>
              <td>{e.joinDate ? String(e.joinDate).slice(0, 10) : "-"}</td>
            </tr>
          ))}

          {employees.length === 0 && (
            <tr>
              <td colSpan="7" className="empty">No employees found.</td>
            </tr>
          )}
        </tbody>
      </table>
    </div>
  );
}
