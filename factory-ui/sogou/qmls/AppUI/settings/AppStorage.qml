import QtQuick 2.9
import QtQuick.LocalStorage 2.0

Item {
    readonly property string databaseName: "settings"

    signal storageError(string errorData)

    QtObject {
        id: self
        property var db
    }

    // 从数据库中获取数据
    function getValue(key, callback) {
        if (!self.db) {
            return
        }

        var obj;
        try {
            self.db.transaction(function (tx) {
                var result = tx.executeSql('SELECT * FROM data WHERE name=?', key)
                if (result.rows.length === 1) {
                    obj = result.rows[0].value
                    callback(obj)
                }
            })
        } catch (err) {
            storageError("getValue: " + err)
        }

        return obj;
    }

    // 将数据保存到数据库
    function setValue(key, value) {
        if (!self.db) {
            return
        }
        try {
            self.db.transaction(function (tx) {
                var result = tx.executeSql('SELECT * FROM data WHERE name=?', key)
                if (result.rows.length === 1) {
                    if(value.constructor === Object) {
                        tx.executeSql('UPDATE data SET VALUE=? WHERE name=?', [JSON.stringify(value), key]);
                    } else {
                        tx.executeSql('UPDATE data SET VALUE=? WHERE name=?', [value, key]);
                    }
                } else {
                    if(value.constructor === Object) {
                        tx.executeSql('INSERT INTO data VALUES (?,?)', [key, JSON.stringify(value)]);
                    } else {
                        tx.executeSql('INSERT INTO data VALUES (?,?)', [key, value]);
                    }
                }
            })
        } catch (err) {
            storageError("setValue: " + err)
        }
    }

    // 移除
    function clearValue(key) {
        if (!self.db) {
            return
        }
        try {
            self.db.transaction(function (tx) {
                var result = tx.executeSql('SELECT * FROM data WHERE name=?', key)
                if (result.rows.length === 1) {
                    tx.executeSql('DELETE FROM data WHERE name=?', key)
                }
            })
        } catch (err) {
            storageError("clearValue: " + err)
        }
    }

    function clearAll() {
        if (!self.db) {
            return
        }
        try {
            self.db.transaction(function (tx) {
                tx.executeSql('DELETE FROM data')
            })
        } catch (err) {
            storageError("clearValue: " + err)
        }
    }

    // 初始化数据库对象
    function initDatabase() {
        self.db = LocalStorage.openDatabaseSync(databaseName, "1.0", "", 100000);
        try {
            self.db.transaction(function (tx) {
                tx.executeSql('CREATE TABLE IF NOT EXISTS data (name TEXT, value TEXT)')
            })
        } catch (err) {
            storageError("initDatabase: " + err)
        }
    }

    Component.onCompleted: {
        initDatabase();
    }
}
