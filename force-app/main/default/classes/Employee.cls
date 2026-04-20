public with sharing class Employee {

    // ── AUTO-PROPERTY ────────────────────────────────────────────────────
    // 'public String Name { get; set; }' is shorthand for:
    //    private String _Name;
    //    public String getName() { return _Name; }
    //    public void setName(String v) { _Name = v; }
    // The compiler generates the private backing field automatically.
    public String Name { get; set; }

    // ── READ-ONLY PROPERTY ───────────────────────────────────────────────
    // Only 'get' is defined — there is no 'set'.
    // External code can READ EmployeeId but CANNOT write to it.
    // The Id is set once in the constructor and never changed.
    public String EmployeeId { get; private set; }
    //                                  ^^^^^^^ 'private set' means:
    //  - The set accessor EXISTS (the class itself can write to it).
    //  - But it is PRIVATE — external code cannot call it.

    // ── COMPUTED PROPERTY (custom get logic) ─────────────────────────────
    // 'AnnualSalary' is computed from the monthly salary field.
    // External code reads it like a field: emp.AnnualSalary
    // But behind the scenes, a calculation happens.
    private Decimal monthlySalary;
    private static Integer count = 0;
    private Decimal AnnualSalary {
        // 'get' accessor: what happens when someone reads this property.
        get {
            // Multiply monthly by 12 and return the result.
            return monthlySalary * 12;
        }
        // 'set' accessor: what happens when someone assigns to this property.
        // 'value' is a special keyword in set accessors — it holds the assigned value.
        set {
            // Validation before storing.
            if (value < 0) {
                throw new IllegalArgumentException('Salary cannot be negative');
            }
            // Divide by 12 and store as monthly (derived storage).
            monthlySalary = value / 12;
        }
    }

    // ── PROPERTY WITH SIDE EFFECTS ───────────────────────────────────────
    private String departmt;
    private Datetime lastDeptChange;
    public String Department {
        get { return departmt; }
        set {
            // When department changes, also record the timestamp.
            // This side-effect logic is invisible to the caller — encapsulation at work.
            if (departmt != value) {   // Only update if value actually changed
                lastDeptChange = Datetime.now();
            }
            departmt = value;
        }
    }

    // Constructor sets EmployeeId once — uses the private set accessor internally.
    public Employee(String name, String dept, Decimal annualSalary) {
        // 'EmployeeId' — uses the private set accessor to assign the ID.
        //   External code cannot do this assignment, but WE can because we're inside the class.
        this.EmployeeId = 'EMP-' + String.valueOf(Datetime.now().getTime());
        this.Name = name;
        this.Department = dept;
        this.AnnualSalary = annualSalary;   // Calls the set accessor, which divides by 12
    }

    public void getParameters(){
        count++;
        system.debug('EmployeeId: '+EmployeeId);
        system.debug('Name: '+Name);
        system.debug('Department: '+Department);
        system.debug('monthlySalary: '+monthlySalary);
        system.debug('AnnualSalary: '+AnnualSalary);
        system.debug('lastDeptChange: '+lastDeptChange);
        system.debug('departmt: '+departmt);
        system.debug('count: '+count);
    }
}
