const db = require("../config/db");

// ================= GET ALL PLANTS =================
const getAllPlants = (req, res) => {
    db.query("SELECT * FROM plants", (err, results) => {
        if (err) return res.status(500).json(err);
        res.json(results);
    });
};

// ================= GET PLANT BY ID =================
const getPlantById = (req, res) => {
    db.query(
        "SELECT * FROM plants WHERE plant_id = ?",
        [req.params.id],
        (err, results) => {
            if (err) return res.status(500).json(err);

            if (results.length === 0) {
                return res.status(404).json({
                    message: "Plant not found"
                });
            }

            res.json(results[0]);
        }
    );
};

// ================= SEARCH =================
const searchPlant = (req, res) => {
    db.query(
        "SELECT * FROM plants WHERE common_name LIKE ?",
        [`%${req.query.name}%`],
        (err, results) => {
            if (err) return res.status(500).json(err);
            res.json(results);
        }
    );
};

// ================= ADD =================
const addPlant = (req, res) => {

    const {
        common_name,
        scientific_name,
        family,
        description,
        uses,
        benefits,
        precautions,
        image_url
    } = req.body;

    db.query(
        `INSERT INTO plants
        (common_name, scientific_name, family, description, uses, benefits, precautions, image_url)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
        [
            common_name,
            scientific_name,
            family,
            description,
            uses,
            benefits,
            precautions,
            image_url
        ],
        (err, result) => {

            if (err) return res.status(500).json(err);

            res.json({
                message: "Plant added successfully",
                plantId: result.insertId
            });

        }
    );
};

// ================= UPDATE =================
const updatePlant = (req, res) => {

    const id = req.params.id;

    const {
        common_name,
        scientific_name,
        family,
        description,
        uses,
        benefits,
        precautions,
        image_url
    } = req.body;

    db.query(
        `UPDATE plants
        SET
            common_name=?,
            scientific_name=?,
            family=?,
            description=?,
            uses=?,
            benefits=?,
            precautions=?,
            image_url=?
        WHERE plant_id=?`,
        [
            common_name,
            scientific_name,
            family,
            description,
            uses,
            benefits,
            precautions,
            image_url,
            id
        ],
        (err) => {

            if (err) return res.status(500).json(err);

            res.json({
                message: "Plant Updated Successfully"
            });

        }
    );
};

// ================= DELETE =================
const deletePlant = (req, res) => {

    db.query(
        "DELETE FROM plants WHERE plant_id = ?",
        [req.params.id],
        (err) => {

            if (err) return res.status(500).json(err);

            res.json({
                message: "Plant Deleted Successfully"
            });

        }
    );

};

module.exports = {
    getAllPlants,
    getPlantById,
    searchPlant,
    addPlant,
    updatePlant,
    deletePlant
};