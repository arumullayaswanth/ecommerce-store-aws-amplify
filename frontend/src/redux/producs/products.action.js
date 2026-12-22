import { productActionTypes } from "./products.actionTypes";
import { backend } from "../../backend";

export const getProductByCategory = (category) => async (dispatch) => {
  const { data, error } = await backend()
    .from("products")
    .select("id, name, image_url, price")
    .eq("category", category)
    .order("id");

  if (error) {
    console.log(error);
    return;
  }

  // Same shape the UI already used: [{ routeName, items: [...] }]
  dispatch({
    type: productActionTypes.GET_PRODUCT,
    payload: [
      {
        routeName: category,
        items: data.map((p) => ({
          _id: p.id,
          name: p.name,
          imageUrl: p.image_url,
          price: Number(p.price),
        })),
      },
    ],
  });
};
