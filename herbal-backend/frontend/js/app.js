document.getElementById("addPlantForm").addEventListener("submit", async function (event) {

    event.preventDefault();

    const plantData = {

        common_name: document.getElementById("common_name").value,

        scientific_name: document.getElementById("scientific_name").value,

        family: document.getElementById("family").value,

        description: document.getElementById("description").value,

        uses: document.getElementById("uses").value,

        benefits: document.getElementById("benefits").value,

        precautions: document.getElementById("precautions").value,

        image_url: document.getElementById("image_url").value

    };


    try {

        const response = await fetch("/api/plants", {

            method: "POST",

            headers: {
                "Content-Type": "application/json"
            },

            body: JSON.stringify(plantData)

        });


        const result = await response.json();


        if (response.ok) {

            alert("Plant added successfully! Plant ID: " + result.plantId);

            document.getElementById("addPlantForm").reset();

        } else {

            alert("Error: " + (result.message || "Could not add plant"));

        }

    } catch (error) {

        console.error(error);

        alert("Cannot connect to server. Make sure Node server is running.");

    }

});