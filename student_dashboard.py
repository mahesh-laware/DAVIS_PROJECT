
import tkinter as tk
from tkinter import ttk, messagebox
import mysql.connector
import matplotlib.pyplot as plt
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg

def fetch_data(dept_filter, result_filter):
    try:
        conn = mysql.connector.connect(
            host="localhost",
            user="pyuser",
            password="py123",
            database="student_db"
        )
        cursor = conn.cursor()

        query = """
        SELECT department, total_marks, attendance, result
        FROM students
        WHERE (%s = 'All' OR department = %s)
          AND (%s = 'All' OR result = %s)
        """
        cursor.execute(query, (dept_filter, dept_filter, result_filter, result_filter))
        data = cursor.fetchall()
        conn.close()
        return data

    except:
        messagebox.showerror("Error", "Database connection failed")
        return []

def load_dashboard():
    dept = dept_var.get()
    result = result_var.get()

    data = fetch_data(dept, result)
    if not data:
        messagebox.showinfo("No Data", "No records match the selected filters")
        return

    departments = [d[0] for d in data]
    marks = [d[1] for d in data]
    attendance = [d[2] for d in data]
    results = [d[3] for d in data]

    pass_count = results.count("Pass")
    fail_count = results.count("Fail")

    # Clear previous graphs
    for widget in graph_frame.winfo_children():
        widget.destroy()

    # Create dashboard
    fig, axes = plt.subplots(2, 2, figsize=(10, 8))
    fig.suptitle("Student Performance Dashboard", fontsize=14)

    # Pie chart
    axes[0, 0].pie([pass_count, fail_count], labels=["Pass", "Fail"], autopct="%1.1f%%")
    axes[0, 0].set_title("Pass vs Fail")

    # Histogram
    axes[0, 1].hist(marks, bins=10)
    axes[0, 1].set_title("Marks Distribution")
    axes[0, 1].set_xlabel("Marks")
    axes[0, 1].set_ylabel("Students")

    # Scatter plot
    axes[1, 0].scatter(attendance, marks)
    axes[1, 0].set_title("Attendance vs Marks")
    axes[1, 0].set_xlabel("Attendance (%)")
    axes[1, 0].set_ylabel("Marks")

    # Department-wise average
    dept_avg = {}
    for d, m in zip(departments, marks):
        dept_avg.setdefault(d, []).append(m)

    axes[1, 1].bar(dept_avg.keys(), [sum(v)/len(v) for v in dept_avg.values()])
    axes[1, 1].set_title("Dept-wise Average Marks")
    axes[1, 1].set_xlabel("Department")
    axes[1, 1].set_ylabel("Average Marks")

    fig.tight_layout(rect=[0, 0, 1, 0.95])

    canvas = FigureCanvasTkAgg(fig, master=graph_frame)
    canvas.draw()
    canvas.get_tk_widget().pack()

root = tk.Tk()
root.title("Student Performance Analysis System")
root.geometry("1150x850")

# Title
tk.Label(
    root,
    text="Student Performance Analysis Dashboard",
    font=("Arial", 18, "bold")
).pack(pady=10)

# ---------------- FILTER FRAME ----------------
filter_frame = tk.Frame(root)
filter_frame.pack(pady=10)

# Department Filter
tk.Label(filter_frame, text="Department:", font=("Arial", 11)).grid(row=0, column=0, padx=5)

dept_var = tk.StringVar(value="All")
dept_menu = ttk.Combobox(
    filter_frame,
    textvariable=dept_var,
    values=["All", "CSE", "IT", "ECE", "ME"],
    state="readonly",
    width=10
)
dept_menu.grid(row=0, column=1, padx=5)

# Result Filter
tk.Label(filter_frame, text="Result:", font=("Arial", 11)).grid(row=0, column=2, padx=5)

result_var = tk.StringVar(value="All")
result_menu = ttk.Combobox(
    filter_frame,
    textvariable=result_var,
    values=["All", "Pass", "Fail"],
    state="readonly",
    width=10
)
result_menu.grid(row=0, column=3, padx=5)

# Apply Button
tk.Button(
    filter_frame,
    text="Apply Filters",
    font=("Arial", 11),
    command=load_dashboard
).grid(row=0, column=4, padx=10)


graph_frame = tk.Frame(root)
graph_frame.pack(fill=tk.BOTH, expand=True)

root.mainloop()
