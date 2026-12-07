module SessionsHelper
  def login_destination_hint(path)
    return "ログインするとイベント一覧に進みます。" if path.blank?

    route = recognize_local_path(path)
    case route&.values_at(:controller, :action)
    when %w[events index]
      "ログインするとイベント一覧に進みます。"
    when %w[events new]
      "ログインするとイベントの作成画面に進みます。"
    when %w[events show]
      event = Event.find_by(id: route[:id])
      event ? event_destination_hint(event) : "ログインすると元の画面に戻ります。"
    else
      "ログインすると元の画面に戻ります。"
    end
  end

  private

  def recognize_local_path(path)
    Rails.application.routes.recognize_path(path.split("?", 2).first.to_s)
  rescue ActionController::RoutingError
    nil
  end

  def event_destination_hint(event)
    hint = "ログインすると『#{event.name}』の画面に戻ります。"
    return hint if event.cancelled? || event.ended?

    "#{hint}参加の申し込みはまだなので、戻った画面のボタンから申し込んでください。"
  end
end
