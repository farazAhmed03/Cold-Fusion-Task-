import { useEffect, useState } from "react";
import EmployeeTable from "./EmployeeTable";
import "./styles/style.css";

const BASE_URL = "http://127.0.0.1:3000/api/EmployeeService.cfc";


export default function TeamDirectory() {
  const [employees, setEmployees] = useState([]);
  const [search, setSearch] = useState("");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  // First load (get all)
  useEffect(() => {
    fetchAllEmployees();
  }, []);

  async function fetchAllEmployees() {
    try {
      setLoading(true);
      setError("");
      const res = await fetch(`${BASE_URL}?method=getEmployees`);
      if (!res.ok) throw new Error("API error: getEmployees failed");
      const data = await res.json();
      setEmployees(data);
    } catch (e) {
      setError(e.message);
    } finally {
      setLoading(false);
    }
  }

  async function fetchSearchEmployees(value) {
    const q = value.trim();

    // empty search => load all
    if (!q) {
      fetchAllEmployees();
      return;
    }

    try {
      setLoading(true);
      setError("");
      const res = await fetch(
        `${BASE_URL}?method=searchEmployees&q=${encodeURIComponent(q)}`
      );
      if (!res.ok) throw new Error("API error: searchEmployees failed");
      const data = await res.json();
      setEmployees(data);
    } catch (e) {
      setError(e.message);
    } finally {
      setLoading(false);
    }
  }

  function handleSearchChange(value) {
    setSearch(value);

    // simple debounce
    clearTimeout(window.__td_timer);
    window.__td_timer = setTimeout(() => {
      fetchSearchEmployees(value);
    }, 300);
  }

  return (
    <div className="container">
      <h1>Team Directory</h1>

      <input
        className="search"
        value={search}
        onChange={(e) => handleSearchChange(e.target.value)}
        placeholder="Search by first or last name..."
      />

      {error && <div className="error">{error}</div>}
      {loading ? (
        <div className="loading">Loading...</div>
      ) : (
        <EmployeeTable employees={employees} />
      )}
    </div>
  );
}
