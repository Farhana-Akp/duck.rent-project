using System.Data;
using System.Reflection;

namespace duck.rent_Services.Repository.DBContext
{
    public static class TvpHelper
    {
        /// <summary>
        /// Converts a sequence of items into a <see cref="DataTable"/> matching the type's public properties for TVP parameters.
        /// </summary>
        public static DataTable ToDataTable<T>(IEnumerable<T> items)
        {
            var table = new DataTable();

            var properties = typeof(T)
                .GetProperties(BindingFlags.Public | BindingFlags.Instance);

            foreach (var property in properties)
            {
                var propertyType = Nullable.GetUnderlyingType(property.PropertyType)
                                   ?? property.PropertyType;

                table.Columns.Add(property.Name, propertyType);
            }

            foreach (var item in items)
            {
                var row = table.NewRow();

                foreach (var property in properties)
                {
                    row[property.Name] =
                        property.GetValue(item) ?? DBNull.Value;
                }

                table.Rows.Add(row);
            }

            return table;
        }
    }
}
