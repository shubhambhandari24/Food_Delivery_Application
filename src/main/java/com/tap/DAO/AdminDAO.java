package com.tap.DAO;

import com.tap.model.Admin;

public interface AdminDAO {
	Admin getAdminByEmail(String email);

}
