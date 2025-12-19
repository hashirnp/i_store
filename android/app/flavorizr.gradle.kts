import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.np.istore"
            resValue(type = "string", name = "app_name", value = "I-Store")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.np.istore.staging"
            resValue(type = "string", name = "app_name", value = "I-Store STG")
        }
    }
}