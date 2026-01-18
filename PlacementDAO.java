package dao;

import java.sql.*;
import java.util.*;
import model.Placement;
import util.DBConnection;

public class PlacementDAO {

    // ✅ OLD METHOD (DO NOT TOUCH)
    public List<Placement> getByBranch(String branch) {
        List<Placement> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps =
                con.prepareStatement("SELECT * FROM placements WHERE branch=?");
            ps.setString(1, branch);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Placement p = new Placement();
                p.studentName = rs.getString("student_name");
                p.branch = rs.getString("branch");
                p.company = rs.getString("company");
                p.year = rs.getInt("year");
                p.packageLpa = rs.getDouble("package_lpa");
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ NEW SAFE METHOD (FILTERS)
    public List<Placement> getByFilters(String branch, String company, String year) {
        List<Placement> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM placements WHERE 1=1";
            List<String> params = new ArrayList<>();

            if (branch != null && !branch.equals("ALL")) {
                sql += " AND branch=?";
                params.add(branch);
            }
            if (company != null && !company.isEmpty()) {
                sql += " AND company=?";
                params.add(company);
            }
            if (year != null && !year.isEmpty()) {
                sql += " AND year=?";
                params.add(year);
            }

            PreparedStatement ps = con.prepareStatement(sql);

            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Placement p = new Placement();
                p.studentName = rs.getString("student_name");
                p.branch = rs.getString("branch");
                p.company = rs.getString("company");
                p.year = rs.getInt("year");
                p.packageLpa = rs.getDouble("package_lpa");
                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    //  NEW METHOD: filter by minimum package
    public List<Placement> getByMinPackage(double minPackage) {
        List<Placement> list = new ArrayList<>();

        try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement(
                "SELECT * FROM placements WHERE package_lpa >= ?"
            );
        ps.setDouble(1, minPackage);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Placement p = new Placement();
            p.studentName = rs.getString("student_name");
            p.branch = rs.getString("branch");
            p.company = rs.getString("company");
            p.year = rs.getInt("year");
            p.packageLpa = rs.getDouble("package_lpa");
            list.add(p);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
//  NEW METHOD: count placements by year
public int countByYear(int year) {
    int count = 0;
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement(
                "SELECT COUNT(*) FROM placements WHERE year=?"
            );
        ps.setInt(1, year);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            count = rs.getInt(1);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return count;
}
// ✅ NEW METHOD: get placements by year (details)
public List<Placement> getByYear(int year) {
    List<Placement> list = new ArrayList<>();

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement(
                "SELECT * FROM placements WHERE year=?"
            );
        ps.setInt(1, year);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Placement p = new Placement();
            p.studentName = rs.getString("student_name");
            p.branch = rs.getString("branch");
            p.company = rs.getString("company");
            p.year = rs.getInt("year");
            p.packageLpa = rs.getDouble("package_lpa");
            list.add(p);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}

}
