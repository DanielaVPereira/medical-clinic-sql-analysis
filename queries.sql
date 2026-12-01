-- 1. Total billing and completed appointments by medical specialty
SELECT 
    d.specialty,
    COUNT(a.appointment_id) AS completed_appointments,
    SUM(pay.amount_paid) AS total_billed
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN payments pay ON a.appointment_id = pay.appointment_id
WHERE a.status = 'Completed'
GROUP BY d.specialty
ORDER BY total_billed DESC;

-- 2. Appointment count by status and operational impact classification
SELECT 
    status,
    COUNT(*) AS total_appointments,
    CASE 
        WHEN status = 'Completed' THEN 'Billable'
        WHEN status = 'No-Show' THEN 'Lost Slot'
        ELSE 'Reschedulable'
    END AS operational_impact
FROM appointments
GROUP BY status;

-- 3. Repeat patients with 2 or more scheduled appointments
SELECT 
    pt.full_name,
    pt.insurance_type,
    COUNT(a.appointment_id) AS total_appointments
FROM patients pt
JOIN appointments a ON pt.patient_id = a.patient_id
GROUP BY pt.patient_id, pt.full_name, pt.insurance_type
HAVING COUNT(a.appointment_id) >= 2
ORDER BY total_appointments DESC;

-- 4. Paid vs. pending balances by payment method using a CTE
WITH payment_summary AS (
    SELECT 
        payment_method,
        payment_status,
        amount_paid
    FROM payments
)
SELECT 
    payment_method,
    COUNT(*) AS transactions_count,
    ROUND(SUM(amount_paid), 2) AS total_amount,
    ROUND(SUM(CASE WHEN payment_status = 'Pending' THEN amount_paid ELSE 0 END), 2) AS pending_amount
FROM payment_summary
GROUP BY payment_method
ORDER BY pending_amount DESC, total_amount DESC;

-- 5. Total appointments and revenue by patient insurance type
SELECT 
    pt.insurance_type,
    COUNT(a.appointment_id) AS total_appointments,
    ROUND(COALESCE(SUM(pay.amount_paid), 0), 2) AS total_revenue
FROM patients pt
JOIN appointments a ON pt.patient_id = a.patient_id
LEFT JOIN payments pay ON a.appointment_id = pay.appointment_id
GROUP BY pt.insurance_type
ORDER BY total_revenue DESC;
